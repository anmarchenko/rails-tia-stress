# frozen_string_literal: true

module WorkloadPaths
  class Path4072
    INDEX = 4072
    MODEL_OFFSETS = [129, 81, 97, 116, 190, 26, 24, 186, 112, 71].freeze
    SALT = 89233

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
