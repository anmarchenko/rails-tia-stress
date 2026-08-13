# frozen_string_literal: true

module WorkloadPaths
  class Path6829
    INDEX = 6829
    MODEL_OFFSETS = [0, 114, 171, 169, 155, 194, 62, 17, 130, 181, 110, 28].freeze
    SALT = 99806

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
