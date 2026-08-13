# frozen_string_literal: true

module WorkloadPaths
  class Path4077
    INDEX = 4077
    MODEL_OFFSETS = [166, 59, 63, 15, 68, 74, 76, 47, 53, 175].freeze
    SALT = 22769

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
