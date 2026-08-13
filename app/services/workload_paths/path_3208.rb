# frozen_string_literal: true

module WorkloadPaths
  class Path3208
    INDEX = 3208
    MODEL_OFFSETS = [14, 73, 81, 7, 22, 57, 71, 133].freeze
    SALT = 21722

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
