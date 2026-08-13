# frozen_string_literal: true

module WorkloadPaths
  class Path5439
    INDEX = 5439
    MODEL_OFFSETS = [37, 25, 3, 145, 97, 157, 95, 112, 75, 7, 38, 146].freeze
    SALT = 31609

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
