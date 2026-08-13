# frozen_string_literal: true

module WorkloadPaths
  class Path5725
    INDEX = 5725
    MODEL_OFFSETS = [27, 138, 150, 182, 180, 85, 177, 124].freeze
    SALT = 35608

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
