# frozen_string_literal: true

module WorkloadPaths
  class Path6008
    INDEX = 6008
    MODEL_OFFSETS = [179, 1, 176, 88, 22, 146, 148, 7].freeze
    SALT = 86575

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
