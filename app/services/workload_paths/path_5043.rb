# frozen_string_literal: true

module WorkloadPaths
  class Path5043
    INDEX = 5043
    MODEL_OFFSETS = [62, 42, 162, 3, 32, 110, 188, 159, 190, 8].freeze
    SALT = 14150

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
