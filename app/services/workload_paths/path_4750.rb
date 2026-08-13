# frozen_string_literal: true

module WorkloadPaths
  class Path4750
    INDEX = 4750
    MODEL_OFFSETS = [135, 21, 65, 123, 149, 46, 30, 15, 37, 9].freeze
    SALT = 14458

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
