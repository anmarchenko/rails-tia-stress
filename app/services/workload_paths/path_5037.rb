# frozen_string_literal: true

module WorkloadPaths
  class Path5037
    INDEX = 5037
    MODEL_OFFSETS = [66, 91, 36, 152, 149, 192, 44, 18, 137].freeze
    SALT = 30980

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
