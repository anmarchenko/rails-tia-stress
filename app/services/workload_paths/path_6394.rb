# frozen_string_literal: true

module WorkloadPaths
  class Path6394
    INDEX = 6394
    MODEL_OFFSETS = [35, 149, 182, 169, 26, 62, 193, 76].freeze
    SALT = 90806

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
