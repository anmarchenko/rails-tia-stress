# frozen_string_literal: true

module WorkloadPaths
  class Path2698
    INDEX = 2698
    MODEL_OFFSETS = [189, 15, 50, 97, 1, 103, 83, 49, 42, 69, 194].freeze
    SALT = 89519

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
