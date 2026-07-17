import cds from "@sap/cds";

export default class CatalogService extends cds.ApplicationService {

    async init(): Promise<void> {

        this.before("CREATE", "Books", req => {

            if (req.data.stock < 0) {
                req.error(400, "El stock no puede ser negativo.");
            }

        });

        await super.init();
    }

}