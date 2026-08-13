# frozen_string_literal: true

module WorkloadPaths
  class Path0793
    INDEX = 793
    MODEL_OFFSETS = [118, 85, 192, 96, 48, 131, 122, 44, 98, 185].freeze
    SALT = 65970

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
