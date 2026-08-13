# frozen_string_literal: true

module WorkloadPaths
  class Path4884
    INDEX = 4884
    MODEL_OFFSETS = [185, 89, 138, 195, 124, 94, 114, 158, 83, 7, 37, 75].freeze
    SALT = 17203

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
