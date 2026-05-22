package model;

import java.io.Serializable;

public class Costume implements Serializable {
    private int id;
    private String name;
    private String model;
    private String category;
    private float rentalPrice;

    public Costume() {
        super();
    }

    public Costume(String name, String model, String category, float rentalPrice) {
        super();
        this.name = name;
        this.model = model;
        this.category = category;
        this.rentalPrice = rentalPrice;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getModel() { return model; }
    public void setModel(String model) { this.model = model; }
    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }
    public float getRentalPrice() { return rentalPrice; }
    public void setRentalPrice(float rentalPrice) { this.rentalPrice = rentalPrice; }
}
