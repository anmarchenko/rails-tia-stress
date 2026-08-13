# frozen_string_literal: true

module WorkloadPaths
  class Path6970
    INDEX = 6970
    MODEL_OFFSETS = [120, 140, 169, 84, 74, 133, 139, 50, 34].freeze
    SALT = 70896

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
