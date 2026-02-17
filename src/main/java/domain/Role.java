package domain;

public class Role {
    private int id;
    private String namerole;

    public Role() {}

    public Role(int id, String namerole) {
        this.id = id;
        this.namerole = namerole;
    }

    // Геттеры и сеттеры
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNamerole() {
        return namerole;
    }

    public void setNamerole(String namerole) {
        this.namerole = namerole;
    }
}
