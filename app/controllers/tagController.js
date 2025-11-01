const { Tag } = require("../models");

module.exports = {
  getAllTags: async (req, res) => {
    try {
      const tags = await Tag.findAll();
      return res.json(tags);
    } catch (error) {
      console.trace(error);
      return res.json({ error: error });
    }
  },

  createTag: async (req, res) => {
    try {
      const tagData = req.body;

      if (tagData.name) {
        const tagExists = await Tag.findOne({ where: { name: tagData.name } });
        if (!tagExists) {
          const newTag = await Tag.create(tagData);
          return res.json(newTag);
        } else {
          console.log("Ce tag est déja crée");
          return res.json({ error: "Ce tag est déja crée" });
        }
      }
    } catch (error) {
      console.trace(error);
      return res.json({ error: error });
    }
  },

  updateTag: async (req, res) => {
    try {
      const tagData = req.body;
      const tag = await Tag.findByPk(req.params.id);
      if (!tag) return res.sendStatus(404);
      const tagSaved = await tag.update(tagData);
      res.json(tagSaved);
    } catch (error) {
      console.trace(error);
      return res.json({ error: error });
    }
  },

  deleteTag: async (req, res) => {
    try {
      const tag = await Tag.findByPk(req.params.id);
      if (!tag) return res.sendStatus(404);
      await Tag.destroy({
        where: {
          id: req.params.id,
        },
      });
      res.json({ message: "Ce tag a été supprimé" });
    } catch (error) {
      console.trace(error);
      return res.json({ error: error });
    }
  },
};
