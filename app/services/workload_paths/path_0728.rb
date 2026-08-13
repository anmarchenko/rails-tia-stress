# frozen_string_literal: true

module WorkloadPaths
  class Path0728
    INDEX = 728
    MODEL_OFFSETS = [57, 8, 159, 127, 31, 163, 126, 128, 73, 65, 2].freeze
    SALT = 69941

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
