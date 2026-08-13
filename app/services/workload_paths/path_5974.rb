# frozen_string_literal: true

module WorkloadPaths
  class Path5974
    INDEX = 5974
    MODEL_OFFSETS = [105, 99, 39, 174, 24, 173, 182, 47].freeze
    SALT = 11547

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
