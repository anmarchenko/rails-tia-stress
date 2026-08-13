# frozen_string_literal: true

module WorkloadPaths
  class Path6099
    INDEX = 6099
    MODEL_OFFSETS = [113, 98, 173, 188, 189, 76, 193, 13, 135, 153].freeze
    SALT = 51102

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
