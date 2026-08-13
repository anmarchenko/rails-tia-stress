# frozen_string_literal: true

module WorkloadPaths
  class Path1147
    INDEX = 1147
    MODEL_OFFSETS = [22, 101, 197, 9, 146, 79, 50, 192, 194, 92, 148].freeze
    SALT = 87676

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
