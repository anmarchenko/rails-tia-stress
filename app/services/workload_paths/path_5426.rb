# frozen_string_literal: true

module WorkloadPaths
  class Path5426
    INDEX = 5426
    MODEL_OFFSETS = [98, 83, 194, 28, 11, 61, 22, 25, 195, 81, 152, 170].freeze
    SALT = 59383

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
