# frozen_string_literal: true

module WorkloadPaths
  class Path4937
    INDEX = 4937
    MODEL_OFFSETS = [133, 97, 51, 136, 74, 108, 166, 32, 197, 174].freeze
    SALT = 85885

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
