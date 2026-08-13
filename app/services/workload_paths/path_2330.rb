# frozen_string_literal: true

module WorkloadPaths
  class Path2330
    INDEX = 2330
    MODEL_OFFSETS = [153, 125, 141, 129, 105, 176, 198, 17, 168, 126, 166, 107].freeze
    SALT = 57231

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
