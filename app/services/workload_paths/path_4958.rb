# frozen_string_literal: true

module WorkloadPaths
  class Path4958
    INDEX = 4958
    MODEL_OFFSETS = [157, 38, 25, 103, 71, 110, 20].freeze
    SALT = 49795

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
