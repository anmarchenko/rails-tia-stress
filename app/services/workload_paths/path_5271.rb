# frozen_string_literal: true

module WorkloadPaths
  class Path5271
    INDEX = 5271
    MODEL_OFFSETS = [55, 11, 70, 132, 54, 18, 98, 174, 179, 30, 146, 71].freeze
    SALT = 10607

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
