# frozen_string_literal: true

module WorkloadPaths
  class Path4950
    INDEX = 4950
    MODEL_OFFSETS = [169, 189, 42, 184, 120, 94, 132, 149, 174, 36, 117].freeze
    SALT = 57596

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
