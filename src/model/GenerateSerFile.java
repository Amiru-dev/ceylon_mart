package model;

import java.io.FileOutputStream;
import java.io.IOException;
import java.io.ObjectOutputStream;
import util.Env;

public class GenerateSerFile {

    public static void main(String[] args) {
        String username = Env.get("DB_USERNAME");
        String password = Env.get("DB_PASSWORD");
        String dbName = Env.get("DB_NAME");
        String dumpPath = Env.get("MYSQLDUMP_PATH");
        String ip = Env.get("DB_HOST");
        String port = Env.get("DB_PORT");

        if (username == null || username.isBlank()
                || password == null || password.isBlank()) {
            System.err.println("Set DB_USERNAME and DB_PASSWORD environment variables before running GenerateSerFile.");
            return;
        }
        if (dbName == null || dbName.isBlank()) {
            dbName = "ceylon_mart";
        }
        if (dumpPath == null || dumpPath.isBlank()) {
            dumpPath = "C:\\Program Files\\MySQL\\MySQL Server 8.0\\bin\\mysqldump.exe";
        }
        if (ip == null || ip.isBlank()) {
            ip = "localhost";
        }
        if (port == null || port.isBlank()) {
            port = "3306";
        }

        try {
            MySQL2 dbInfo = new MySQL2(username, password, dbName, dumpPath, ip, port);

            try ( FileOutputStream fileOut = new FileOutputStream("dbinfor.ser");  ObjectOutputStream out = new ObjectOutputStream(fileOut)) {
                out.writeObject(dbInfo);
                System.out.println("Serialized data is saved in dbinfor.ser");
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }
}
