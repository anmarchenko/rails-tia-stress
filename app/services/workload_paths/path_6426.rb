# frozen_string_literal: true

module WorkloadPaths
  class Path6426
    INDEX = 6426
    MODEL_OFFSETS = [118, 86, 186, 13, 53, 83, 66, 164, 57, 25].freeze
    SALT = 30210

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
