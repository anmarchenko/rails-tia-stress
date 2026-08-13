# frozen_string_literal: true

module WorkloadPaths
  class Path0765
    INDEX = 765
    MODEL_OFFSETS = [193, 181, 133, 164, 108, 72, 16, 80, 28, 45].freeze
    SALT = 44714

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
