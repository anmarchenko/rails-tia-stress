# frozen_string_literal: true

module WorkloadPaths
  class Path5565
    INDEX = 5565
    MODEL_OFFSETS = [164, 159, 34, 128].freeze
    SALT = 90370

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
