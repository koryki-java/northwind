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

import java.nio.file.Files;
import java.nio.file.Path;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import java.util.TreeSet;
import org.junit.jupiter.api.Test;
import tools.jackson.databind.JsonNode;
import tools.jackson.databind.json.JsonMapper;

class KeysBedTest {

    private static final Path BED = Path.of("src/main/resources/ai/koryki/databases/keys");

    @Test
    void theCatalogStatesWhatTheScriptCreates() throws Exception {
        TreeSet<String> stated = new TreeSet<>();
        JsonNode db = JsonMapper.builder().build().readTree(BED.resolve("db.json").toFile());
        for (JsonNode table : db.get("tables")) {
            String name = table.get("name").asString() + " ";
            for (JsonNode c : table.get("columns")) {
                stated.add(name + c.get("name").asString() + " " + c.get("nullable"));
            }
            if (!table.get("primaryKey").isEmpty()) {
                stated.add(name + "PRIMARY KEY " + strings(table.get("primaryKey")));
            }
            if (table.has("uniqueKeys")) {
                table.get("uniqueKeys").forEach(k -> stated.add(name + "UNIQUE " + strings(k)));
            }
            if (table.has("businessKey")) {
                List<String> key = new ArrayList<>();
                table.get("businessKey").forEach(k -> key.add(k.get("column").asString()));
                stated.add(name + "UNIQUE " + key);
            }
            if (table.has("indexes")) {
                table.get("indexes").forEach(i -> stated.add(name + i.get("name").asString()));
            }
        }

        TreeSet<String> created = new TreeSet<>();
        try (Connection connection = DriverManager.getConnection("jdbc:duckdb:");
                Statement s = connection.createStatement()) {
            s.execute(Files.readString(BED.resolve("keys.sql")));
            try (ResultSet rs =
                    s.executeQuery(
                            """
                            SELECT table_name || ' ' || column_name || ' ' || is_nullable
                            FROM duckdb_columns() WHERE NOT internal
                            UNION ALL
                            SELECT table_name || ' ' || constraint_type
                                || ' [' || array_to_string(constraint_column_names, ', ') || ']'
                            FROM duckdb_constraints()
                            WHERE constraint_type IN ('PRIMARY KEY', 'UNIQUE')
                            UNION ALL
                            SELECT table_name || ' ' || index_name FROM duckdb_indexes()
                            """)) {
                while (rs.next()) {
                    created.add(rs.getString(1));
                }
            }
        }

        assertEquals(created, stated);
    }

    private static List<String> strings(JsonNode node) {
        List<String> values = new ArrayList<>();
        node.forEach(v -> values.add(v.asString()));
        return values;
    }
}
