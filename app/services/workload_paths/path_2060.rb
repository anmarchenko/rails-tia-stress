# frozen_string_literal: true

module WorkloadPaths
  class Path2060
    INDEX = 2060
    MODEL_OFFSETS = [182, 16, 83, 102, 36, 59, 11, 197, 128, 19, 190].freeze
    SALT = 22515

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
