# frozen_string_literal: true

module WorkloadPaths
  class Path4829
    INDEX = 4829
    MODEL_OFFSETS = [135, 126, 40, 88, 28, 134, 18, 133, 60, 26].freeze
    SALT = 22448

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
