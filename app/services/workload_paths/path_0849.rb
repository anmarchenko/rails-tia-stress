# frozen_string_literal: true

module WorkloadPaths
  class Path0849
    INDEX = 849
    MODEL_OFFSETS = [5, 121, 190, 97, 149, 25, 169, 187, 48, 58, 51].freeze
    SALT = 95351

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
