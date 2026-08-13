# frozen_string_literal: true

module WorkloadPaths
  class Path6821
    INDEX = 6821
    MODEL_OFFSETS = [174, 126, 52, 20, 71, 41, 167].freeze
    SALT = 30963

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
