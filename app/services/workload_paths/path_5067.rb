# frozen_string_literal: true

module WorkloadPaths
  class Path5067
    INDEX = 5067
    MODEL_OFFSETS = [191, 97, 141, 190, 186, 197, 66, 112].freeze
    SALT = 25712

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
