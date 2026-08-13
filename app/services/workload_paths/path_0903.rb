# frozen_string_literal: true

module WorkloadPaths
  class Path0903
    INDEX = 903
    MODEL_OFFSETS = [87, 98, 35, 102, 0, 83, 117, 88].freeze
    SALT = 13260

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
