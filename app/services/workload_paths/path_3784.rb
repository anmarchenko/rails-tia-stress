# frozen_string_literal: true

module WorkloadPaths
  class Path3784
    INDEX = 3784
    MODEL_OFFSETS = [68, 144, 0, 183, 41, 190, 40, 152, 101, 164, 28, 61].freeze
    SALT = 64510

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
