# frozen_string_literal: true

module WorkloadPaths
  class Path2238
    INDEX = 2238
    MODEL_OFFSETS = [122, 37, 34, 87, 157].freeze
    SALT = 37030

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
