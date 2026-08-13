# frozen_string_literal: true

module WorkloadPaths
  class Path0712
    INDEX = 712
    MODEL_OFFSETS = [111, 189, 110, 42, 16, 23, 1, 147, 8, 159].freeze
    SALT = 40910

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
