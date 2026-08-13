# frozen_string_literal: true

module WorkloadPaths
  class Path5878
    INDEX = 5878
    MODEL_OFFSETS = [178, 77, 135, 20, 37].freeze
    SALT = 51278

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
