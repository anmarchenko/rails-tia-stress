# frozen_string_literal: true

module WorkloadPaths
  class Path5817
    INDEX = 5817
    MODEL_OFFSETS = [162, 115, 45, 133, 123, 184, 74, 16, 173, 136, 181].freeze
    SALT = 37309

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
