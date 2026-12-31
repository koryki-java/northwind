/*
 * Copyright 2025-2026 Johannes Zemlin
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing,
 * software distributed under the License is distributed on an
 * "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
 * KIND, either express or implied.  See the License for the
 * specific language governing permissions and limitations
 * under the License.
 */

package ai.koryki.northwind.catalog;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import java.util.TreeSet;
import java.util.stream.Stream;
import org.junit.jupiter.api.Test;
import tools.jackson.databind.JsonNode;
import tools.jackson.databind.json.JsonMapper;

/**
 * Every model says in its own words what its db.json says: the label, comment and description of
 * each column, and of each part of a nested column, are in the attribute and in its members. What a
 * model leaves out is read from the schema, in the language of the schema, so a German heading that
 * shows an English word is one nobody wrote.
 */
class CatalogWordingTest {

    private static final Path RESOURCES = Path.of("src/main/resources");
    private static final JsonMapper JSON = JsonMapper.builder().build();
    private static final List<String> WORDS = List.of("label", "comment", "description");

    private static Path dbOf(Path model) {
        for (Path dir = model.getParent(); dir != null; dir = dir.getParent()) {
            if (Files.exists(dir.resolve("db.json"))) {
                return dir.resolve("db.json");
            }
        }
        throw new IllegalStateException("no db.json above " + model);
    }

    private static boolean said(JsonNode node, String word) {
        JsonNode value = node == null ? null : node.get(word);
        return value != null && !value.isNull() && !value.asString().isBlank();
    }

    private static void compare(String where, JsonNode schema, JsonNode model, List<String> gaps) {
        for (String word : WORDS) {
            if (said(schema, word) && !said(model, word)) {
                gaps.add(where + " " + word);
            }
        }
    }

    private static void parts(String where, JsonNode concept, JsonNode members, List<String> gaps) {
        JsonNode entries = concept.get("entries");
        if (entries == null) {
            return;
        }
        entries.properties()
                .forEach(
                        entry -> {
                            if (!entry.getValue().isObject()) {
                                return;
                            }
                            JsonNode member = members == null ? null : members.get(entry.getKey());
                            String path = where + "/" + entry.getKey();
                            compare(path, entry.getValue(), member, gaps);
                            parts(
                                    path,
                                    entry.getValue(),
                                    member == null ? null : member.get("members"),
                                    gaps);
                        });
    }

    private static List<String> gapsOf(Path modelFile) throws IOException {
        JsonNode db = JSON.readTree(dbOf(modelFile).toFile());
        JsonNode model = JSON.readTree(modelFile.toFile());
        List<String> gaps = new ArrayList<>();
        for (JsonNode table : db.get("tables")) {
            String tableName = table.get("name").asString();
            JsonNode entity = null;
            for (JsonNode e : model.get("entities")) {
                String of =
                        e.hasNonNull("table")
                                ? e.get("table").asString()
                                : e.get("name").asString();
                if (of.equals(tableName)) {
                    entity = e;
                }
            }
            if (entity == null) {
                continue;
            }
            for (JsonNode column : table.get("columns")) {
                JsonNode concept = column.get("concept");
                if (concept == null && column.hasNonNull("conceptRef")) {
                    JsonNode shared = db.get("concepts");
                    concept =
                            shared == null ? null : shared.get(column.get("conceptRef").asString());
                }
                if (concept == null) {
                    continue;
                }
                String columnName = column.get("name").asString();
                JsonNode attribute = null;
                for (JsonNode a : entity.get("attributes")) {
                    String of =
                            a.hasNonNull("column")
                                    ? a.get("column").asString()
                                    : a.get("name").asString();
                    if (of.equals(columnName)) {
                        attribute = a;
                    }
                }
                if (attribute == null) {
                    continue;
                }
                String where = tableName + "." + columnName;
                compare(where, concept, attribute, gaps);
                // the parts of a shared concept are its notion's to say, unless the attribute has
                // members of its own, which replace the notion's and have to say every part
                if (column.has("concept") || attribute.hasNonNull("members")) {
                    parts(where, concept, attribute.get("members"), gaps);
                }
            }
        }
        JsonNode shared = db.get("concepts");
        if (shared != null) {
            JsonNode notions = model.get("notions");
            shared.properties()
                    .forEach(
                            concept -> {
                                JsonNode notion =
                                        notions == null ? null : notions.get(concept.getKey());
                                String where = "concept:" + concept.getKey();
                                compare(where, concept.getValue(), notion, gaps);
                                parts(
                                        where,
                                        concept.getValue(),
                                        notion == null ? null : notion.get("members"),
                                        gaps);
                            });
        }
        return gaps;
    }

    @Test
    void everyModelLeavesNoWordToItsSchema() throws IOException {
        List<Path> models;
        try (Stream<Path> walk = Files.walk(RESOURCES)) {
            models =
                    walk.filter(p -> p.getFileName().toString().equals("model.json"))
                            .sorted()
                            .toList();
        }
        assertFalse(models.isEmpty());

        List<String> gaps = new ArrayList<>();
        for (Path model : models) {
            for (String gap : gapsOf(model)) {
                gaps.add(RESOURCES.relativize(model) + ": " + gap);
            }
        }
        assertEquals(List.of(), gaps);
    }

    /** A query can be translated from English to a language that names all that English names. */
    @Test
    void everyLanguageOfNorthwindNamesTheSame() throws IOException {
        Path root = RESOURCES.resolve("ai/koryki/databases/northwind");
        JsonNode en = JSON.readTree(root.resolve("model/en/model.json").toFile());
        Set<String> measures = measures(root.resolve("measures.json"));
        for (String language : List.of("de", "es", "fr", "it", "pt")) {
            Path dir = root.resolve("model/" + language);
            JsonNode model = JSON.readTree(dir.resolve("model.json").toFile());
            assertEquals(meant(en), meant(model), language);
            assertEquals(measures, measures(dir.resolve("measures.json")), language);
        }
    }

    /** The English names of tables, columns and links, each link with its relations. */
    private static Set<String> meant(JsonNode model) {
        Set<String> names = new TreeSet<>();
        for (JsonNode entity : model.get("entities")) {
            for (JsonNode a : entity.get("attributes")) {
                names.add(english(entity, "table") + "." + english(a, "column"));
            }
        }
        for (JsonNode link : model.get("links")) {
            names.add(english(link, "canonical") + " " + link.get("relations"));
        }
        return names;
    }

    private static String english(JsonNode node, String field) {
        return node.get(node.hasNonNull(field) ? field : "name").asString();
    }

    private static Set<String> measures(Path file) {
        Set<String> names = new TreeSet<>();
        for (var table : JSON.readTree(file.toFile()).get("tables").properties()) {
            for (JsonNode m : table.getValue()) {
                names.add(table.getKey() + "." + m.get("name").asString());
            }
        }
        return names;
    }
}
