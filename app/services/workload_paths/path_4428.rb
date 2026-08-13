# frozen_string_literal: true

module WorkloadPaths
  class Path4428
    INDEX = 4428
    MODEL_OFFSETS = [102, 91, 27, 196, 133, 76, 99, 22, 162, 191].freeze
    SALT = 31337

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
