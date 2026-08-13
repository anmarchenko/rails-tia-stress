# frozen_string_literal: true

module WorkloadPaths
  class Path2813
    INDEX = 2813
    MODEL_OFFSETS = [69, 0, 145, 12, 32, 52, 15, 29, 18, 153].freeze
    SALT = 23552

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
