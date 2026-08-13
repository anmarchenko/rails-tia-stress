# frozen_string_literal: true

module WorkloadPaths
  class Path3604
    INDEX = 3604
    MODEL_OFFSETS = [189, 32, 51, 157, 198, 3, 93, 42, 196, 135].freeze
    SALT = 90645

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
