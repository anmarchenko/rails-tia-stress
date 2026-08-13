# frozen_string_literal: true

module WorkloadPaths
  class Path5203
    INDEX = 5203
    MODEL_OFFSETS = [98, 47, 68, 107, 182, 79, 2, 157, 133].freeze
    SALT = 77711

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
