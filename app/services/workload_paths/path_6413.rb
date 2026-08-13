# frozen_string_literal: true

module WorkloadPaths
  class Path6413
    INDEX = 6413
    MODEL_OFFSETS = [173, 14, 25, 27, 84, 147, 57, 12, 29, 170, 112, 144].freeze
    SALT = 49289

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
