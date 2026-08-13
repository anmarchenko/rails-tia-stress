# frozen_string_literal: true

module WorkloadPaths
  class Path1230
    INDEX = 1230
    MODEL_OFFSETS = [29, 135, 25, 196, 1, 162, 119, 192, 186, 43, 100].freeze
    SALT = 34221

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
