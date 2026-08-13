# frozen_string_literal: true

module WorkloadPaths
  class Path4075
    INDEX = 4075
    MODEL_OFFSETS = [21, 135, 130, 3, 164, 74, 14, 185].freeze
    SALT = 66492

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
