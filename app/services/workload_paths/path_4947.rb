# frozen_string_literal: true

module WorkloadPaths
  class Path4947
    INDEX = 4947
    MODEL_OFFSETS = [160, 120, 22, 36, 141, 152, 146, 1, 66, 31, 88, 175].freeze
    SALT = 12764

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
