# frozen_string_literal: true

module WorkloadPaths
  class Path0723
    INDEX = 723
    MODEL_OFFSETS = [68, 111, 190, 122, 152, 10, 9, 1, 163, 150, 128].freeze
    SALT = 67481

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
