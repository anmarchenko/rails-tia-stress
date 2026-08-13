# frozen_string_literal: true

module WorkloadPaths
  class Path6827
    INDEX = 6827
    MODEL_OFFSETS = [106, 141, 157, 146, 10, 136, 89, 26, 104, 152, 162, 51].freeze
    SALT = 89120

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
