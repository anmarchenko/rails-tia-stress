# frozen_string_literal: true

module WorkloadPaths
  class Path6065
    INDEX = 6065
    MODEL_OFFSETS = [55, 108, 194, 18, 64, 161, 61, 140, 71].freeze
    SALT = 70933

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
