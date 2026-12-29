package ai.koryki.northwind.mariadb;

import ai.koryki.northwind.loader.Connections;
import ai.koryki.northwind.loader.Script;
import java.io.IOException;
import java.nio.file.Path;
import java.sql.Connection;
import java.sql.SQLException;

public class BuildComplex {

    public static void main(String[] args) throws IOException, SQLException {
        if (args.length < 1) {
            throw new IllegalArgumentException("usage: BuildComplex <scripts directory>");
        }
        Path dir = Path.of(args[0]);

        try (Connection connection = Connections.open("mariadb")) {
            connection.setAutoCommit(false);
            Script.executeScript(connection, dir.resolve("data_check_complex.sql"));
            connection.commit();
        }
    }
}
