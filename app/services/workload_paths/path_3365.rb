# frozen_string_literal: true

module WorkloadPaths
  class Path3365
    INDEX = 3365
    MODEL_OFFSETS = [91, 162, 164, 198, 2, 32, 133, 170, 117].freeze
    SALT = 82113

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
